<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table>
			
			<!-- mới -->
			<tr>
            <td class="align-c" colspan="3" style="width:80%">
                <b>PHỤ LỤC</b>
            </td>
            <td style="width:17% vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                        <br/>(<i>
                            <xsl:value-of select="$moTaBieuMau"/>
                        </i>)
                    </div>
                </div>	
            </td>
			 
        </tr>
		 <tr>
                <td class="bketitle" colspan="3">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
          </tr>
        <tr>
            <td class="bketitle" colspan="3">
                <b>
                    <xsl:value-of select="$tenPL1"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c" colspan="3">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
            </td>
        </tr>
			<!-- end -->
                <tr>
                    <td class="align-c" colspan="3">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[02] Tên người nộp thuế: </b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td><!--style:height="25"-->
                </tr>
                <tr>
                    <td class="align-l">
                        <b>[03]</b> Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <xsl:if test="$ttkthue/DLyThue">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="not($ttkthue/DLyThue)">
                    <tr>
                        <td class="align-l">
                            <b>[04] Tên đại lý thuế (nếu có): </b> 
                        </td>
                    </tr>
                    <tr>
                        <td class="align-l">
                            <b>[05]</b> Mã số thuế: </td>
                    </tr>
                </xsl:if>
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
				
		<!-- Phụ lục 01-6/GTGT -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL01_6_GTGT">	
		<xsl:variable name="pl06" select="HSoThueDTu/HSoKhaiThue/PLuc/PL01_6_GTGT"/>
			<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'01-6/GTGT'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
        <xsl:with-param name="tenPL" select="'BẢNG PHÂN BỔ THUẾ GIÁ TRỊ GIA TĂNG CHO ĐỊA PHƯƠNG NƠI ĐÓNG TRỤ SỞ CHÍNH VÀ  CHO CÁC ĐỊA PHƯƠNG NƠI CÓ CƠ SỞ SẢN XUẤT TRỰC THUỘC KHÔNG THỰC HIỆN HẠCH TOÁN KẾ TOÁN '"/> 
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai thuế GTGT mẫu số 01/GTGT)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
<div class="ghichu">			
			     <div class="align-l"><b> [06]</b> Số thuế phải nộp của người nộp thuế: <xsl:value-of select="ihtkk:formatNumber($pl06/ct06)"/></div>
			     <div class="align-l"><b> [07]</b> Doanh thu chưa có thuế GTGT của sản phẩm sản xuất ra của người nộp thuế: <xsl:value-of select="ihtkk:formatNumber($pl06/ct07)"/></div>
			     
</div>
		     	<div class="donvitien"> <i>Đơn vị tiền: đồng Việt Nam</i></div>
						<table class="tkhai_table">
							<tr>
							   <td class="align-c" rowspan="2"><b>STT</b></td>
							   <td class="align-c" rowspan="2"><b>Tên cơ sở sản xuất trực thuộc</b></td>
							   <td class="align-c" rowspan="2"><b>Mã số thuế</b></td>
							   <td class="align-c" rowspan="2"><b>Cơ quan thuế trực tiếp quản lý</b></td>
							   <td class="align-c" colspan="3"><b>Doanh thu của sản phẩm sản xuất của cơ sở sản xuất trực thuộc</b></td>
							   <td class="align-c" colspan="2" rowspan="2"><b>Số thuế phải nộp cho từng địa phương nơi có cơ sở sản xuất trực thuộc</b></td>
							   <td class="align-c" colspan="2" rowspan="2"><b>Số thuế phải nộp cho từng địa phương nơi có cơ sở sản 
							   xuất trực thuộc trong trường hợp [06] &lt; [16]</b></td>
							</tr>
							<tr>
							   <td class="align-c"><b>Hàng hóa chịu thuế suất 5%</b></td>
							   <td class="align-c"><b>Hàng hóa chịu thuế suất 10%</b></td>
							   <td class="align-c"><b>Tổng </b></td>								
							</tr>
                            <tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)</td>
								<td class="align-c" colspan="2">(8)</td>
								<td class="align-c" colspan="2">(9)</td>								
							</tr>
                            <tr>
								<td class="align-c"><b>[08]</b></td>
								<td class="align-c"><b>[09]</b></td>
                                <td class="align-c"><b>[10]</b></td>
								<td class="align-c"><b>[11]</b></td>
     							<td class="align-c"><b>[12]</b></td>
                                <td class="align-c"><b>[13]</b></td>
								<td class="align-c"><b>[14] = [12] + [13]</b></td>
								<td class="align-c" colspan="2"><b>[15] = 1%x[12]+ 2%x[13]</b></td>
                                <td class="align-c" colspan="2"><b>[17] = [06] x ([14]/[07])</b></td>
							</tr>
						  <xsl:for-each select="$pl06/PBoGTGTKhongHTKT/PBoThueGTGTChoDiaPhuong/PhanBoGTGT">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct09"/></td>
							  <td class="align-c"><xsl:value-of select="ct10"/></td>
							  <td class="align-l"><xsl:value-of select="ct11_ct"/> - <xsl:value-of select="ct11_cct"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(DThuSPSXCuaCSSXPhuThuoc/ct12)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(DThuSPSXCuaCSSXPhuThuoc/ct13)"/></td>
							  <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(DThuSPSXCuaCSSXPhuThuoc/ct14)"/></td>							  							  
      						  <td class="align-r" colspan="2"><xsl:value-of select="ihtkk:formatNumber(ct15)"/></td>
							  <td class="align-r" colspan="2"><xsl:value-of select="ihtkk:formatNumber(ct17)"/></td>	
							 </tr>					  
							</xsl:for-each>
                           <tr>
                               <td class="align-r" colspan="7"><b>Tổng cộng:</b></td>
                               <td class="align-c"><b>[16]</b></td>
                               <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($pl06/PBoGTGTKhongHTKT/ct16)"/></td>
                               <td class="align-c"><b>[18]</b></td>
                               <td class="align-r"> <xsl:value-of select="ihtkk:formatNumber($pl06/PBoGTGTKhongHTKT/ct18)"/></td>
							</tr>
					</table>  
<div class="ghichu">					
					 <table>
					   <tr>
                         <td class="align-l"> <b>Số thuế phải nộp cho địa phương nơi có trụ sở chính ([19] = [06] - [16]):  <xsl:value-of select="ihtkk:formatNumber($pl06/PBoGTGTKhongHTKT/ct19)"/></b></td>
                      </tr>
					   <tr>
                         <td class="align-l"> <b>Số thuế phải nộp cho địa phương nơi có trụ sở chính trong trường hợp [06] &lt; [16]   ([20] = [06] - [18]): <xsl:value-of select="ihtkk:formatNumber($pl06/PBoGTGTKhongHTKT/ct20)"/></b></td>
					   </tr>
             		</table>
	</div>             		
		      </div>
			</div>
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>	  			
			<xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
		<!-- Kết thúc PL 01-6/GTGT -->
		
				
	</xsl:template>		
</xsl:stylesheet>
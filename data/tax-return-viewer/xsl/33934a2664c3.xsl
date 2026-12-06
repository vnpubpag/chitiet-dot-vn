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
            <table class="tb_header">
			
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
<!-- Phụ lục PL 03-4/TNDN -->
	<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL03_4_TNDN">	
		<xsl:variable name="pl03-4_tndn" select="HSoThueDTu/HSoKhaiThue/PLuc/PL03_4_TNDN"/>
			<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'03-4/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
        <xsl:with-param name="tenPL" select="'THUẾ THU NHẬP DOANH NGHIỆP ĐÃ NỘP Ở NƯỚC NGOÀI ĐƯỢC TRỪ TRONG KỲ TÍNH THUẾ'"/> 
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo tờ khai quyết toán thuế thu nhập doanh nghiệp số 03/TNDN)'"/>
	  </xsl:call-template>
			<div class="ndungtkhai_div">	
			<div class="content">
						<table class="tkhai_table">
							<tr>
							   <td class="align-c" rowspan="2"><b>STT</b></td>
							   <td class="align-c" rowspan="2"><b>Tên và địa chỉ của Người nộp thuế khấu trừ thuế ở nước ngoài</b></td>
							   <td class="align-c" colspan="2"><b>Thu nhập nhận được ở nước ngoài</b></td>
							   <td class="align-c" colspan="2"><b>Thuế thu nhập đã nộp ở nước ngoài cho phần thu nhập nhận đuợc </b></td>
							   <td class="align-c" colspan="2"><b>Thu nhập chịu thuế theo Luật thuế TNDN </b></td>
   							   <td class="align-c" colspan="3"><b>Xác định thuế thu nhập đã nộp ở nước ngoài được trừ </b></td>
							</tr>
							<tr>
                               <td class="align-c"><b>Ngoại tệ</b></td>
                               <td class="align-c"><b>Đồng Việt Nam</b></td>
                               <td class="align-c"><b>Ngoại tệ</b></td>
                               <td class="align-c"><b>Đồng Việt Nam</b></td>
                               <td class="align-c"><b>Ngoại tệ</b></td>
                               <td class="align-c"><b>Đồng Việt Nam</b></td>
                               <td class="align-c"><b>Thuế suất thuế TNDN (%)</b></td>
                               <td class="align-c"><b>Số thuế phải nộp theo Luật thuế TNDN</b></td>
                               <td class="align-c"><b>Số thuế đã nộp ở nước ngoài được khấu trừ </b></td>
							</tr>
                            <tr>
								<td class="align-c">(1)</td>
								<td class="align-c">(2)</td>
								<td class="align-c">(3)</td>
								<td class="align-c">(4)</td>
								<td class="align-c">(5)</td>
								<td class="align-c">(6)</td>
								<td class="align-c">(7)=(3)+(5)</td>
								<td class="align-c">(8)= (4)+(6)</td>
								<td class="align-c">(9)</td>
								<td class="align-c">(10)= (8)x(9)</td>								
								<td class="align-c">(11)</td>
							</tr>
							<xsl:for-each select="$pl03-4_tndn/BangThongTinThueTNDNDaNopNN/TTinThueTNDNDaNopNN">
									<xsl:variable name="currentRows" select="position()"/>
							<tr>
							  <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							  <td class="align-l"><xsl:value-of select="ct2"/></td>
							  <td class="number align-r"><xsl:value-of select="TNhapNhanDuocONNgoai/ct3"/></td>
							  <td class="number align-r"><xsl:value-of select="TNhapNhanDuocONNgoai/ct4"/></td>
      						  <td class="number align-r"><xsl:value-of select="ThueTNhapDaNop/ct5"/></td>
							  <td class="number align-r"><xsl:value-of select="ThueTNhapDaNop/ct6"/></td>
							  <td class="number align-r"><xsl:value-of select="ThuNhapChiuThue/ct7"/></td>
      						  <td class="number align-r"><xsl:value-of select="ThuNhapChiuThue/ct8"/></td>
                              <td class="number align-r"><xsl:value-of select="XacDinhThueDuocTru/ct9"/></td>
                              <td class="number align-r"><xsl:value-of select="XacDinhThueDuocTru/ct10"/></td>
                              <td class="number align-r"><xsl:value-of select="XacDinhThueDuocTru/ct11"/></td>      						  
							  </tr>
							</xsl:for-each>
						    <tr>
						        <td/>
						        <td class="align-c"><b>Tổng cộng</b></td>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongNgoaiTeTNNN"/></b></td>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongDongVNTNNN"/></b></td>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongNgoaiTeDaNopTNNN"/></b></td>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongDongVNDaNopTNNN"/></b></td>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongNgoaiTeChiuThueTNDN"/></b></td>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongDongVNChiuThueTNDN"/></b></td>
						        <td/>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongThuePNopTNDN"/></b></td>
						        <td class="align-r"><b class="number"><xsl:value-of select="$pl03-4_tndn/tongThueDuocKhauTru"/></b></td>
						    </tr> 
					</table>  
		      </div>
			</div>
					<table style="page-break-inside: avoid;width:100%">
<tr>
<td>					
			<xsl:call-template name="tkhaiFooter"/>	
			<div><i><u><b>Ghi chú:</b></u> - TNDN: thu nhập doanh nghiệp.</i></div>
			<div><i>- Cột ngoại tệ: ghi rõ loại ngoại tệ</i></div>
							<div id="sigDiv"/>
</td>
</tr>
</table>			
		</xsl:if>
<!-- Kết thúc PL 03-4/TNDN -->
	   
	</xsl:template>		
</xsl:stylesheet>
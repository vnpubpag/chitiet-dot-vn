<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="tkhaiHeader-pluc-02-2-NTNN-TT80">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
		<xsl:variable name="kieuKy_">
           <xsl:value-of select="'K'"/>
       </xsl:variable>
        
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
                        <b>Kỳ tính thuế:</b>  Từ ngày
                     <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> đến ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>
                     <!--<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/> -->
                    </td>  
                </tr>
                <tr>
                    <td class="align-l">
					<br/>
                        <b>Bên Việt Nam khấu trừ và nộp thuế thay: </b> 
                        <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td><!--style:height="25"-->
                </tr>
                <tr>
                    <td class="align-l">
                        Mã số thuế nộp thay của Bên Việt Nam: <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                
            </table>
        </div>
    </xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<br/><span>  Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span>
	<div class="footer_div">
		<table>
		<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td width="15%"/>
				<td width="55%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
		
			<tr>
				
				<td width="25%">
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b><br/> 					
					Họ và tên: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/> <br/> <br/>	
					Chứng chỉ hành nghề số: <xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<td width="15%">
				
					 <br/> <br/>
					
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="55%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="55%" style="text-align:center"/>
				</xsl:if>
			</tr>
		
			<tr>
				
				<td width="25%"/>
				<td width="15%"/>
				<td width="55%" class="align-c">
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
        <xsl:variable name="ghiChuPL1" select="'(Kèm theo Tờ khai Quyết toán thuế Nhà thầu nước ngoài mẫu: 02/NTNN)'"/>
		<xsl:variable name="ghiChuPL2" select="''"/>
		<xsl:variable name="ghiChuPL3" select="''"/>
		
	<!--start phu luc 02-2/NTNN - BẢNG KÊ CÁC NHÀ THẦU NƯỚC NGOÀI  -->
  <xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PL02_2_NTNN">	
	<xsl:variable name="pluc01" select="HSoThueDTu/HSoKhaiThue/PLuc/PL02_2_NTNN"/>	
	<xsl:call-template name="tkhaiHeader-pluc-02-2-NTNN-TT80">
		<xsl:with-param name="mauTKhai" select="'02-2/NTNN'"/>
		<xsl:with-param name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ CÁC NHÀ THẦU PHỤ THAM GIA HỢP ĐỒNG NHÀ THẦU '"/>
		<xsl:with-param name="ghiChuPL" select="'(Kèm theo Tờ khai Quyết toán thuế Nhà thầu nước ngoài mẫu: 02/NTNN)'"/>
	  </xsl:call-template>
	<div class="ndungtkhai_div">
			<div class="content">
                 <div/>
		    <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>STT</b></td>
				            <td class="align-c" rowspan="2"><b>Tên nhà thầu phụ</b></td>
							<td class="align-c" rowspan="2"><b>Mã số thuế của nhà thầu phụ tại Việt Nam (nếu có)</b></td>
							<td class="align-c" colspan="2"><b>Nhà thầu nước ngoài ký hợp đồng</b></td>
							<td class="align-c" rowspan="2"><b>Loại hàng hóa, dịch vụ</b></td>
							<td class="align-c" rowspan="2"><b>Địa điểm thực hiện</b></td>
							<td class="align-c" colspan="2"><b>Thời hạn hợp đồng</b></td>
							
							<td class="align-c" rowspan="2"><b>Giá trị của Hợp đồng</b></td>
							<td class="align-c" rowspan="2"><b>Doanh thu chưa bao gồm thuế giá trị gia tăng</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>Tên Nhà thầu nước ngoài</b></td>
							<td class="align-c"><b>Mã số thuế của Nhà thầu nước ngoài tại Việt Nam (nếu có)</b></td>
		                    <td class="align-c"><b>Từ ngày</b></td>
							<td class="align-c"><b>Đến ngày</b></td>
						</tr>
						<tr>
							<td class="align-c"><b>(1)</b></td>
							<td class="align-c"><b>(2)</b></td>
							<td class="align-c"><b>(3)</b></td>
							<td class="align-c"><b>(4)</b></td>
							<td class="align-c"><b>(5)</b></td>
							<td class="align-c"><b>(6)</b></td>
							<td class="align-c"><b>(7)</b></td>
							<td class="align-c"><b>(8a)</b></td>
	                        <td class="align-c"><b>(8b)</b></td>
	     					<td class="align-c"><b>(9)</b></td>
							<td class="align-c"><b>(10)</b></td>
							
						</tr>
				        <xsl:for-each select="$pluc01/BKCacNTPhu/CTietBKCacNTPhu">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
							    <td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-l"><xsl:value-of select="ct2"/></td>
								<td class="align-c"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ct4"/></td>
								<td class="align-l"><xsl:value-of select="ct5"/></td>
								<td class="align-l"><xsl:value-of select="ct6_ten"/></td>
								<td class="align-l"><xsl:value-of select="ct7_ten"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct8a,'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="ihtkk:stringDatetime(ct8b,'dd/mm/yyyy')"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>
								
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>
							</tr>
						</xsl:for-each>
						    <tr>
							    <td class="align-c" colspan="9"><b>Tổng cộng</b></td>
							    
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc01/tong_ct9)"/></b></td>
                                
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pluc01/tong_ct10)"/></b></td>
						    </tr>	  
			      </table>	
</div>
</div>
<table style="page-break-inside: avoid;" width="100%">
<tr>
<td>
		<xsl:call-template name="tkhaiFooter"/>
<div id="sigDiv"/>
</td>
</tr>
</table>			
	</xsl:if>
	<!--end phu luc 02-2NTNN-->
	
	</xsl:template>		
</xsl:stylesheet>
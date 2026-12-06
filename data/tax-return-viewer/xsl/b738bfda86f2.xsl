<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThueDTu/TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="TBaoThueDTu/DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-pluc">	
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="tKhai"/>
        <xsl:param name="tenPL"/>
        <xsl:param name="tenPL1"/>	
        <xsl:param name="ghiChuPL"/>
        
        <div class="header_div">			
            <table style="width:100%">
			
			<!-- mới -->
			<tr>
            <td class="align-c" style="width:80%">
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
                <td class="bketitle">
					<b>
						<xsl:value-of select="$tenPL"/>
					</b>
                </td>
          </tr>
        <tr>
            <td class="bketitle">
                <b>
                    <xsl:value-of select="$tenPL1"/>
                </b>
            </td>
        </tr>
        <tr>
            <td class="align-c">
                <i>
                    <xsl:value-of select="$ghiChuPL"/>
                </i>
            </td>
        </tr>
			<!-- end -->
                <tr>
                    <td class="align-c" colspan="2">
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư  số 156/2013/TT-BTC ngày 06/11/2013 của Bộ Tài chính'"/>		
				
<!--Bắt đầu PL01-2/TTĐB-->
	-<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_2_TTDB">			
	<xsl:variable name="pl02" select="HSoThueDTu/HSoKhaiThue/PLuc/Pluc_01_2_TTDB"/>	
	<xsl:variable name="ghiChuPL" select="'(Kèm theo Tờ khai Thuế tiêu thụ đặc biệt mẫu số 01/TTĐB)'"/>
		<xsl:call-template name="tkhaiHeader-pluc">
		<xsl:with-param name="mauTKhai" select="'01-2/TTĐB'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="tenPL" select="'BẢNG KÊ HOÁ ĐƠN HÀNG HOÁ MUA VÀO CHỊU THUẾ TIÊU THỤ ĐẶC BIỆT '"/>
		<xsl:with-param name="ghiChuPL" select="$ghiChuPL"/>
	  </xsl:call-template>	  
			<div class="ndungtkhai_div">
				<div class="content">
	<div class="ghichu">	 			
				<div class="align-l"><b>I.Bảng tính thuế TTĐB của nguyên liệu mua vào:</b></div>
	</div>			
				<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">                 
					<tr>                     
						<td class="align-c" rowspan="2"><b>STT</b></td>                     
						<td class="align-c" colspan="3"><b>Chứng từ hoặc biên lai nộp thuế TTĐB</b> </td>                     
						<td class="align-c" rowspan="2"><b>Tên nguyên liệu đã nộp thuế TTĐB</b></td>                     
						<td class="align-c" rowspan="2"><b>Số lượng đơn vị nguyên liệu mua vào</b></td>                     
						<td class="align-c" rowspan="2"><b>Thuế TTĐB đã nộp</b></td>                     
						<td class="align-c" rowspan="2"><b>Thuế TTĐB trên 1 đơn vị nguyên liệu mua vào</b></td>    
						<td class="align-c" rowspan="2"><b>Số thuế TTĐB đã khấu trừ các kỳ trước</b></td>                     
						<td class="align-c" rowspan="2"><b>Số thuế TTĐB chưa được khấu trừ đến kỳ này</b></td>
					  </tr>                    
					  <tr>                     
					    <td class="align-c"><b>Ký hiệu</b></td>                     
					    <td class="align-c"><b>Số</b></td>                     
					    <td class="align-c"><b>Ngày, tháng, năm phát hành</b></td>                   
					  </tr>                   
					  <tr>                    
					    <td class="align-c">(1)</td>                    
					    <td class="align-c">(2)</td>                    
					    <td class="align-c">(3)</td>                    
					    <td class="align-c">(4)</td>                    
					    <td class="align-c">(5)</td>                    
					    <td class="align-c">(6)</td>                    
					    <td class="align-c">(7)</td>                   
					    <td class="align-c">(8)=(7)/(6)</td>                    
					    <td class="align-c">(9)</td>                    
					    <td class="align-c">(10)</td>                    
					   </tr>
					<xsl:for-each select="$pl02/TTinThueNLMVao/ChiTietThueTTDBNLMVao/ThueNLMVao">
					<xsl:variable name="currentRows" select="position()"/>
					<tr>
						<td class="align-c"><xsl:value-of select="$currentRows"/></td>             
						<td class="align-l"><xsl:value-of select="BienLaiChungTuNopThueTTDB/ct2"/></td>                    
						<td class="align-l"><xsl:value-of select="BienLaiChungTuNopThueTTDB/ct3"/></td>
						<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(BienLaiChungTuNopThueTTDB/ct4, 'dd/mm/yyyy')"/></td>                    
						<td class="align-l"><xsl:value-of select="ct5"/></td>                    
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>                    
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>                    
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct8)"/></td>                    
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct9)"/></td>                    
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct10)"/></td>                    
					 </tr>  
					 </xsl:for-each>                
					 <tr>                    
						<td/>                    
						<td class="align-c" colspan="3"><b>Tổng cộng</b></td>                    
						<td/>                    
						<td/>                    
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/TTinThueNLMVao/tong_ct7)"/></b></td>
						<td class="align-r"/>                    
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/TTinThueNLMVao/tong_ct9)"/></b></td>                    	
						<td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/TTinThueNLMVao/tong_ct10)"/></b></td>                 	
						</tr>                
                 </table> 	
                    <br/>
 	<div class="ghichu">	 	                   
      			<div class="align-l"><b>II.Bảng tính thuế TTĐB của nguyên liệu được khấu trừ:</b></div>
  </div>    			
				<div class="donvitien"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">  
						 <tr>                     
							<td class="align-c">STT</td>                     
							<td class="align-c"><b>Mặt hàng tiêu thụ</b></td>                     
							<td class="align-c"><b>Số lượng</b></td>                     
							<td class="align-c"><b>Tên nguyên liệu chịu thuế TTĐB đầu vào</b></td>                     
							<td class="align-c"><b>Lượng nguyên liệu trên 1 đơn vị sản phẩm tiêu thụ</b></td>                     
							<td class="align-c"><b>Thuế TTĐB trên 1 đơn vị nguyên liệu đầu vào</b></td>                     
						    <td class="align-c"><b>Tổng thuế TTĐB đầu vào được khấu trừ</b></td>                    
						  </tr>                   
					    <tr>                    
						   <td class="align-c">(1)</td>                    
						   <td class="align-c">(2)</td>                    
						   <td class="align-c">(3)</td>                    
						   <td class="align-c">(4)</td>                    
						   <td class="align-c">(5)</td>                    
						   <td class="align-c">(6)</td>                    
						   <td class="align-c">(7)=(3)x(5)x(6)</td>                    
				 	    </tr>                    
				<xsl:for-each select="$pl02/TTinThueNLDuocKTru/ChiTietThueTTDBNLDuocKTru/ThueNLDuocKTru">
					<xsl:variable name="currentRows" select="position()"/>
					<tr>
						<td class="align-c"><xsl:value-of select="$currentRows"/></td>                    
						<td class="align-l"><xsl:value-of select="ct2"/></td>                    
						<td class="align-r"><xsl:value-of select="ct3"/></td>
						<td class="align-l"><xsl:value-of select="ct4"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>                    
					</tr>     
				</xsl:for-each>               
					<tr>                    
						<td/>                    
						<td class="align-c"><b>Tổng cộng</b></td>                    
						<td/>                    
						<td/>                    
						<td/>                    
						<td/>                    
					    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber($pl02/TTinThueNLDuocKTru/tong_ct7)"/></b></td>                    
					</tr>                
					</table> 
	<div class="ghichu">	 					
					<div><i>(TTĐB: tiêu thụ đặc biệt; GTGT: giá trị gia tăng</i></div>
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
   </xsl:template>		
</xsl:stylesheet>
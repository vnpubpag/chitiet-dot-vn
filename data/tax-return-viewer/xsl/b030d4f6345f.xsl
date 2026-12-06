<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<!--<div style="width:80% ">-->
					<xsl:value-of select="$ghuchuTK_"/>
				<!--</div>-->
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_QT_LNCL_01">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				<tr>   
                    <td class="align-c">
                     <i>Áp dụng đối với: </i> <xsl:value-of select="$tkchinh/Header/apDung_ten"/>	
                    </td>   	 
           	    </tr>	
				 <tr>   
                    <td class="align-c">
                     [01] Kỳ tính lợi nhuận sau thuế còn lại sau khi trích lập các quỹ: Từ 
                     <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,'dd/mm/yyyy')"/> đến  <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay,'dd/mm/yyyy')"/>
                     <!--<xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/> -->
                    </td>   	 
           	   </tr>	
           	   <tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							[02] Lần đầu: [x] [03] Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							[02] Lần đầu: [ ] [03] Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
        
                
				<tr>
					<td>
						<br/>
						
						<table class="ttinnnt_table">
						   <tr>
                    <td colspan="3">
                        <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        [05] Mã số thuế:
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                
                
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[06] Tên đại lý thuế (nếu có): </b>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            [07] Mã số thuế:
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <b>[08] </b> Hợp đồng đại lý thuế: Số  
                        </td>
                        <td colspan="2"> Ngày: 
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[06] Tên đại lý thuế (nếu có): </b>
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                           [07] Mã số thuế:
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                    
                    <tr>
                        <td>
                            <b>[08] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                        </td>
                        <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                        </td>
                    </tr>
		     </xsl:if>
						</table>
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày  29/9/2021 của Bộ trưởng Bộ Tài chính)'"/>
		 <xsl:call-template name="tkhaiHeader_QT_LNCL_01">
		<xsl:with-param name="mauTKhai" select="'01/QT-LNCL'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
               <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"> <b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã chỉ tiêu</b></td>
						<td class="align-c"><b>Số tiền</b></td>
					</tr>
				
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
					</tr>
					<tr>
						  <td class="align-c"><b>A</b></td>
						   <td class="align-l"><b>Xác định số lợi nhuận sau thuế còn lại sau khi trích lập các quỹ phải nộp ngân sách nhà nước</b></td>
						   <td class="align-c"><b>[09]</b></td>
						   <td class="align-c"/>
				    </tr>
					<tr>
						  <td class="align-c">1</td>
						   <td class="align-l">Lợi nhuận sau thuế thu nhập doanh nghiệp</td>
						   <td class="align-c"><b>[10]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct10)"/></td>

				</tr>
				<tr>
						  <td class="align-c">2</td>
						   <td class="align-l">Các khoản phân phối, trích lập các quỹ theo quy định được trừ ([11]=[12]+[13]+…+[16])</td>
						   <td class="align-c"><b>[11]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct11)"/></td>
				</tr>		
					<tr>
						  <td class="align-c">2.1</td>
						   <td class="align-l">Chia lãi cho các thành viên góp vốn liên kết theo quy định của hợp đồng kinh tế (nếu có)</td>
						   <td class="align-c"><b>[12]</b></td>
                           <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct12)"/></td>

				</tr>	
					<tr>
						  <td class="align-c">2.2</td>
						   <td class="align-l">Bù đắp khoản lỗ của các năm trước đã hết thời hạn được trừ vào lợi nhuận trước thuế</td>
						   <td class="align-c"><b>[13]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct13)"/></td>
				</tr>		
					<tr>
						  <td class="align-c">2.3</td>
						   <td class="align-l">Trích quỹ đầu tư phát triển</td>
						   <td class="align-c"><b>[14]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct14)"/></td>
				</tr>		
					<tr>
						  <td class="align-c">2.4</td>
						   <td class="align-l">Trích quỹ khen thưởng, phúc lợi</td>
						   <td class="align-c"><b>[15]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct15)"/></td>
				</tr>		
					<tr>
						  <td class="align-c">2.5</td>
						   <td class="align-l">Trích quỹ thưởng người quản lý doanh nghiệp, kiểm soát viên</td>
						   <td class="align-c"><b>[16]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct16)"/></td>
				</tr>	
				<tr>
						  <td class="align-c"><b>B</b></td>
						   <td class="align-l"><b>Lợi nhuận sau thuế còn lại sau khi trích lập các quỹ phải nộp ([17]=[10]-[11])</b></td>
						   <td class="align-c"><b>[17]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct17)"/></td>
				    </tr>	
				    <tr>
						  <td class="align-c"><b>C</b></td>
						   <td class="align-l"><b>Số lợi nhuận sau thuế còn lại nộp thừa kỳ trước chuyển sang kỳ này</b></td>
						   <td class="align-c"><b>[18]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct18)"/></td>
				    </tr>	
				    <tr>
						  <td class="align-c"><b>D</b></td>
						   <td class="align-l"><b>Số lợi nhuận sau thuế còn lại đã tạm nộp đến thời hạn nộp hồ sơ khai quyết toán</b></td>
						   <td class="align-c"><b>[19]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct19)"/></td>
				    </tr>	
				        <tr>
						  <td class="align-c"><b>E</b></td>
						   <td class="align-l"><b>Chênh lệch giữa số phải nộp của kỳ tính thuế và số đã tạm nộp đến thời hạn nộp hồ sơ khai quyết toán ([20]=[17]-[19])</b></td>
						   <td class="align-c"><b>[20]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct20)"/></td>
				    </tr>
				        <tr>
						  <td class="align-c"><b>F</b></td>
						   <td class="align-l"><b>Số lợi nhuận sau thuế còn lại còn phải nộp đến thời hạn nộp hồ sơ khai quyết toán ([21]=[17]-[18]-[19])</b></td>
						   <td class="align-c"><b>[21]</b></td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct21)"/></td>
				    </tr>
						</table>
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
		<xsl:call-template name="tkhaiFooter"/> 
		<div>         <b><u><i>Ghi chú:</i></u> </b></div> 
				<div><i>        1. Tờ khai mẫu số 01/QT-LNCL được mặc định áp dụng đối với hoạt động sản xuất kinh doanh thông thường của người nộp thuế. Trường hợp người nộp thuế có các hoạt động đặc thù “Hoạt động xổ số kiến thiết, xổ số điện toán” thì phải lựa chọn để khai riêng đối với hoạt động đặc thù đó. </i></div>
							<div><i>        2. Chỉ tiêu [18]: NNT kê khai số lợi nhuận sau thuế còn lại nộp thừa kỳ trước chuyển sang bù trừ với số lợi nhuận sau thuế còn lại phải nộp kỳ này.</i></div>
				
<div id="sigDiv"/>
</td></tr>
</table>		
	</xsl:template>		
</xsl:stylesheet>
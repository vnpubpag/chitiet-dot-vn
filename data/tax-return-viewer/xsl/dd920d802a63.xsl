<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader09KK-TNCN">
        <xsl:param name="mauTKhai"/>
        <xsl:param name="moTaBieuMau"/>
        <xsl:param name="ghuchuTK"/>
        <div class="header_div">			
            <table class="ttinnnt_table">						
                <tr>
            <td style="width:80%;text-align:center">	
                <b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
                <br/>-------------------------
            </td>
            <td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
                <div class="bieu_mau_div">
                    <div>Mẫu số: <b>
                            <xsl:value-of select="$mauTKhai"/>
                        </b>
                        <br/>
                        <span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau"/>
                            ) </span>
                    </div>
                </div>	
            </td>
			 
        </tr> 
        <tr>
            <td class="tentkhai">
                <xsl:value-of select="translate($ttkthue/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
            </td>
        </tr>
        <tr>
            <td class="mtatentkhai">
                <div style="width:80% ">
                    <xsl:value-of select="$ghuchuTK"/>
                </div>
            </td>						
        </tr>
                <tr>
                    <td class="align-c">
                        <b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>								
                      
                    </td>
                </tr>
                <tr>
                    <td class="align-c">	
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">						
                            <b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
                        <xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">						
                            <b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
                    </td>
       
                </tr>
                
            </table>
            <br/>
            <table class="ttinnnt_table">
                <tr>
                    <td colspan="3">
                        <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[05] Mã số thuế: </b>
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                    </td>
                    <td colspan="2">
                        <b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                    </td>
                    <td>
                        <b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                    </td>
                    <td>
                        <b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                    </td>
                     </tr>
                    <tr>
                    <td>
                        <b>[12]</b> Số tài khoản ngân hàng (nếu có): <xsl:value-of select="$tkchinh/ct12"/>
                    </td>
                       <td colspan="2">
                        <b>[12a]</b> Mở tại: <xsl:value-of select="$tkchinh/ct12a"/>
                    </td>
                </tr>
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[13] Tên đại lý thuế (nếu có): </b>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[14] Mã số thuế: </b>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[15]</b> Địa chỉ: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[16]</b> Quận/Huyện: 
                        </td>
                        <td colspan="2">
                            <b>[17] </b>Tỉnh/Thành phố: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[18]</b> Điện thoại: 
                        </td>
                        <td>
                            <b>[19]</b> Fax: 
                        </td>
                        <td>
                            <b>[20]</b> E-mail: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[21] </b> Hợp đồng đại lý thuế: Số  
                        </td>
                        <td colspan="2"> Ngày: 
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[13] Tên đại lý thuế (nếu có): </b>
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[14] Mã số thuế: </b>
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[15]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[16]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                        </td>
                        <td colspan="2">
                            <b>[17] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[18]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                        </td>
                        <td>
                            <b>[19]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                        </td>
                        <td>
                            <b>[20]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[21] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                        </td>
                        <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                        </td>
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
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader09KK-TNCN">
		<xsl:with-param name="mauTKhai" select="'09/KK-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="'(Dành cho cá nhân có thu nhập từ tiền lương, tiền công và cá nhân có thu nhập từ kinh doanh)'"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
							<table class="tkhai_table">
							    <tr>
								   <td class="align-c"><b>STT</b></td>
								   <td class="align-c" colspan="3"><b>Chỉ tiêu</b></td>
								   <td class="align-c"><b>Mã chỉ tiêu </b></td>
								   <td class="align-c"><b>Số tiền</b></td>
								 </tr>
								 <tr>
								   <td class="align-c">(1)</td>
								   <td class="align-c" colspan="3">(2)</td>
								   <td class="align-c">(3)</td>
								   <td class="align-c">(4)</td>
								 </tr>
								 <tr>
								   <td class="align-c" rowspan="5">1</td>
								   <td class="align-l" colspan="3">Tổng thu nhập chịu thuế (TNCT) trong kỳ [22]=[23]+[26]</td>
								   <td class="align-c">[22]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/TongTNCTTrongKy/ct22"/></td>
								 </tr>  
								 <tr>
								   <td class="align-c" rowspan="3">a</td>
								   <td class="align-l" colspan="2">Tổng TNCT phát sinh tại Việt Nam </td>
								   <td class="align-c">[23]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/TongTNCTTrongKy/ct23"/></td>
								 </tr>		
								<tr>
								   <td class="align-l" rowspan="2">Trong đó</td>
								   <td>Tổng TNCT làm căn cứ tính giảm thuế</td>
								   <td class="align-c">[24]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/TongTNCTTrongKy/ct24"/></td>
								 </tr>
								<tr>
								   <td>Tổng TNCT được miễn giảm theo Hiệp định</td>
								   <td class="align-c">[25]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/TongTNCTTrongKy/ct25"/></td>
								 </tr>
								<tr>
								   <td class="align-c">b</td>
								   <td colspan="2">Tổng TNCT phát sinh ngoài Việt Nam</td>
								   <td class="align-c">[26]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/TongTNCTTrongKy/ct26"/></td>
								 </tr>	
								<tr>
								   <td class="align-c" rowspan="6">2</td>
								   <td class="align-l" colspan="3">Các khoản giảm trừ [27]=[28]+[29]+[30]+[31]+[32]</td>
								   <td class="align-c">[27]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/CacKhoanGiamTru/ct27"/></td>
								 </tr>  							 
								 <tr>
								   <td class="align-c">a</td>
								   <td class="align-l" colspan="2">Cho bản thân cá nhân</td>
								   <td class="align-c">[28]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/CacKhoanGiamTru/ct28"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">b</td>
								   <td class="align-l" colspan="2">Cho những người phụ thuộc được giảm trừ</td>
								   <td class="align-c">[29]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/CacKhoanGiamTru/ct29"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">c</td>
								   <td class="align-l" colspan="2">Từ thiện, nhân đạo, khuyến học</td>
								   <td class="align-c">[30]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/CacKhoanGiamTru/ct30"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">d</td>
								   <td class="align-l" colspan="2">Các khoản đóng bảo hiểm được trừ</td>
								   <td class="align-c">[31]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/CacKhoanGiamTru/ct31"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">e</td>
								   <td class="align-l" colspan="2">Khoản đóng quỹ hưu trí tự nguyện được trừ</td>
								   <td class="align-c">[32]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/CacKhoanGiamTru/ct32"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">3</td>
								   <td class="align-l" colspan="3">Tổng thu nhập tính thuế [33]=[22]-[25]-[27]</td>
								   <td class="align-c">[33]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/ct33"/></td>
								 </tr>	
								 <tr>
								   <td class="align-c">4</td>
								   <td class="align-l" colspan="3">Tổng số thuế thu nhập cá nhân (TNCN) phát sinh trong kỳ</td>
								   <td class="align-c">[34]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/ct34"/></td>
								 </tr>								
								 <tr>
								   <td class="align-c" rowspan="4">5</td>
								   <td class="align-l" colspan="3">Tổng số thuế đã tạm nộp, đã khấu trừ, đã nộp trong kỳ  [35]=[36]+[37]+[38]</td>
								   <td class="align-c">[35]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopTrongKy/ct35"/></td>
								 </tr>  							 
								 <tr>
								   <td class="align-c">a</td>
								   <td class="align-l" colspan="2">Đã khấu trừ</td>
								   <td class="align-c">[36]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopTrongKy/ct36"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">b</td>
								   <td class="align-l" colspan="2">Đã tạm nộp</td>
								   <td class="align-c">[37]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopTrongKy/ct37"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">c</td>
								   <td class="align-l" colspan="2">Đã nộp ở nước ngoài được giảm trừ (nếu có)</td>
								   <td class="align-c">[38]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopTrongKy/ct38"/></td>
								 </tr>	
                                  <tr>
								   <td class="align-c" rowspan="3">6</td>
								   <td class="align-l" colspan="3">Tổng số thuế TNCN được giảm trong kỳ [39]=[40]+[41]</td>
								   <td class="align-c">[39]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoGiamTrongKy/ct39"/></td>
								 </tr>  							 
								 <tr>
								   <td class="align-c">a</td>
								   <td class="align-l" colspan="2">Tổng số thuế TNCN được giảm do làm việc trong khu kinh tế</td>
								   <td class="align-c">[40]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoGiamTrongKy/ct40"/></td>
								 </tr>	
							 <tr>
								   <td class="align-c">b</td>
								   <td class="align-l" colspan="2">Tổng số thuế TNCN được giảm khác </td>
								   <td class="align-c">[41]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoGiamTrongKy/ct41"/></td>
								 </tr>									 
								 <tr>
								   <td class="align-c">7</td>
								   <td class="align-l" colspan="3">Tổng số thuế còn phải nộp trong kỳ [42]=[34]-[35]-[39] &gt;= 0</td>
								   <td class="align-c">[42]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/ct42"/></td>
								 </tr>	
								  <tr>
								   <td class="align-c" rowspan="5">8</td>
								   <td class="align-l" colspan="3">Tổng số thuế nộp thừa trong kỳ [43] = [34]-[35]-[39] &lt; 0</td>
								   <td class="align-c">[43]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopThuaTrongKy/ct43"/></td>
								 </tr>  
								 <tr>
								   <td class="align-c" rowspan="3">a</td>
								   <td class="align-l" colspan="2">Tổng số thuế đề nghị hoàn trả [44]=[45]+[46]</td>
								   <td class="align-c">[44]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopThuaTrongKy/ct44"/></td>
								 </tr>		
								 <tr>
								   <td class="align-l" rowspan="2">Trong đó</td>
								   <td>Số thuế hoàn trả vào tài khoản người nộp thuế</td>
								   <td class="align-c">[45]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopThuaTrongKy/ct45"/></td>
								 </tr>
								<tr>
								   <td>Số thuế bù trừ cho khoản phải nộp Ngân sách nhà nước khác</td>
								   <td class="align-c">[46]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopThuaTrongKy/ct46"/></td>
								 </tr>
								<tr>
								   <td class="align-c">c</td>
								   <td colspan="2">Tổng số thuế bù trừ cho các phát sinh của kỳ sau [47]=[43]-[44]</td>
								   <td class="align-c">[47]</td>
								   <td class="number align-r"><xsl:value-of select="$tkchinh/SoNopThuaTrongKy/ct47"/></td>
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
					   
	</xsl:template>		
</xsl:stylesheet>